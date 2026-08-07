From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: process for dropping package that is a frequently-used dependency
Date: Fri, 07 Aug 2026 10:03:49 +0000
Message-ID: <548704.c5215630259@nixpkgs.nixlore.dev>
In-Reply-To: <548704@nixpkgs.nixlore.dev>
References: <548704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/548704#issuecomment-5215630259
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  I am very much against rolling back the entire thing, because that is not helpful.
>
So, if a package uses an OPTIONAL deprecated dependency, are you against to rollback the package with removed OPTIONAL deprecated dependency? With the risk of breaking thousand of users? Did you ever work in an IT department?

> We have tracking issues open for two years
>
Not all users are NixOS members so most of the end users don't land on NixOS repos to read RFC and similar. The point is that the end-users didn't receive any deprecation warnings during the nixos rebuild process about these GTK packages. If you were tracking the issue for two years, you should add the mentioned warning for the end-users for two years during the rebuild process. So here is the NixOS Team itself that is not following the RFC policies.
