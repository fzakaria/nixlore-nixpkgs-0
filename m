From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdbook-rss-feed: tell the difference with the full package
Date: Tue, 18 Aug 2026 11:35:20 +0000
Message-ID: <553380.rc3803649773@nixpkgs.nixlore.dev>
In-Reply-To: <553380.rc3799553174@nixpkgs.nixlore.dev>
References: <553380@nixpkgs.nixlore.dev> <553380.rc3799553174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553380#discussion_r3803649773
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/md/mdbook-rss-feed-full/package.nix b/pkgs/by-name/md/mdbook-rss-feed-full/package.nix
> @@ -0,0 +1,9 @@
> +{
> +  mdbook-rss-feed,
> +  ...

Oh ! I didn't think about this case

I removed

Could it be best to add something like this ?

```suggestion
  withAtom ? true,
  withJsonFeed ? true,
```
