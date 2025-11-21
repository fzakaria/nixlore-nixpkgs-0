From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnextcloudapp: allow convenient filtering in allowNonSourcePredicate
Date: Fri, 21 Nov 2025 18:36:44 +0000
Message-ID: <463347.c3564193722@nixpkgs.nixlore.dev>
In-Reply-To: <463347@nixpkgs.nixlore.dev>
References: <463347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463347#issuecomment-3564193722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can replace name with appName which would be less confusing overall I hope.

Edit:

```
       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowNonSourcePredicate = pkg: builtins.elem (lib.getName pkg) [
             "notify_push"
           ];
         }
```
