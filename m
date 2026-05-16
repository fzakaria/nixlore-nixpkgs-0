From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] paperless-ngx-beta: init at 3.0.0-beta.rc1
Date: Sat, 16 May 2026 02:11:33 +0000
Message-ID: <517478.c4465130197@nixpkgs.nixlore.dev>
In-Reply-To: <517478@nixpkgs.nixlore.dev>
References: <517478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517478#issuecomment-4465130197
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> a) having v3 early (there's a bunch of new features) and

We are not going to add prereleases of 3.0.0 as we generally try to avoid prerelease software in nixpkgs as much as possible to reduce maintenance and churn.

> b) having v2 and v3 in parallel for a while, because there are quite a few major breaking changes (dropping encryption, API v1, dropping some old DB migrations, etc)
>
> Do you think it'd make sense to maybe have paperless-ngx_3 in parallel to v2 for a while?

I want to avoid that and so far I have not even thought about it. Dropping old DB migrations is probably not so relevant for us and the other breaking changes I would just eat and properly write int the nixos changelog.

Why do we want to avoid it? We need to maintain compatibility in the module and dependencies, especially only used for paperless, must stay compatible.
