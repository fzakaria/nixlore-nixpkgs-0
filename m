From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corteza: 2024.9.2 -> 2024.9.9
Date: Sun, 23 Aug 2026 16:25:05 +0000
Message-ID: <555051.rc3838999037@nixpkgs.nixlore.dev>
In-Reply-To: <555051.rc3831873771@nixpkgs.nixlore.dev>
References: <555051@nixpkgs.nixlore.dev> <555051.rc3831873771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555051#discussion_r3838999037
X-GitHub-Login: lucasew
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

You can, and then fetchpatch the PR here
