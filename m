From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certificate-ripper: 2.4.1 -> 2.7.1
Date: Sun, 05 Apr 2026 15:04:00 +0000
Message-ID: <480088.c4189024403@nixpkgs.nixlore.dev>
In-Reply-To: <480088@nixpkgs.nixlore.dev>
References: <480088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480088#issuecomment-4189024403
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe rerunning with the latest version (2.7.1) should resolve the failing build

I think it may be missing

`__darwinAllowLocalNetworking = true;`
