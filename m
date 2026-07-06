From: "zhouringer" <zhouringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/cloud-images: add configFile hooks
Date: Mon, 06 Jul 2026 17:58:06 +0000
Message-ID: <534637.r4638432979@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637#pullrequestreview-4638432979
X-GitHub-Login: zhouringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the ability to have these be null feels like a foot gun which doesn't need to be exposed. I would just use the existing configurations as the default, and people can override the settings if they so desire.
