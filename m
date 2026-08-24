From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corteza: 2024.9.2 -> 2024.9.9
Date: Mon, 24 Aug 2026 09:19:25 +0000
Message-ID: <555051.rc3842138496@nixpkgs.nixlore.dev>
In-Reply-To: <555051.rc3831873771@nixpkgs.nixlore.dev>
References: <555051@nixpkgs.nixlore.dev> <555051.rc3831873771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555051#discussion_r3842138496
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/corteza/CVE-2026-6093.patch b/pkgs/by-name/co/corteza/CVE-2026-6093.patch
> @@ -0,0 +1,11 @@
> +--- a/server/store/adapters/rdbms/drivers/mssql/json.go
> ++++ b/server/store/adapters/rdbms/drivers/mssql/json.go
> +@@ -27,7 +27,7 @@ func jsonPath(pp ...any) (string, error) {
> + 		switch path := p.(type) {
> + 		case string:
> + 			sql.WriteString(".")
> +-			sql.WriteString(strings.ReplaceAll(path, "'", `\'`))

I've opened https://github.com/cortezaproject/corteza/pull/2343, and added a comment linking the patch to there, but I haven't fetched it with `fetchpatch` yet, as I think it's against the guidelines to fetch patches from git repos that aren't in the release stream, just in case they drop out from under us and disappear.
