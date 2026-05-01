From: "epireyn" <epireyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: nodejs_20 EOL -> nodejs_24
Date: Fri, 01 May 2026 10:24:35 +0000
Message-ID: <515341.c4358876931@nixpkgs.nixlore.dev>
In-Reply-To: <515341@nixpkgs.nixlore.dev>
References: <515341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515341#issuecomment-4358876931
X-GitHub-Login: epireyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [upstream Dockerfile](https://github.com/slskd/slskd/blob/master/Dockerfile) uses nodejs_22, maybe we can be conservative and use that major version too instead?

As you wish, I based myself on the requirements needing at least version 18 and took the latest working version available to avoid more work in the near future. But we can follow upstream if you feel more like it
