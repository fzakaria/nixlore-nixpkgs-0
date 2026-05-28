From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm_10: 10.34.0 -> 10.34.4
Date: Thu, 28 May 2026 23:19:13 +0000
Message-ID: <525381.c4569115941@nixpkgs.nixlore.dev>
In-Reply-To: <525381@nixpkgs.nixlore.dev>
References: <525381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525381#issuecomment-4569115941
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
n8n-pnpm-deps>  ERR_PNPM_MISSING_TARBALL_INTEGRITY  Cannot install package "xlsx@https://cdn.sheetjs.com/xlsx-0.20.2/xlsx-0.20.2.tgz": its lockfile entry has no "integrity" field, so pnpm cannot verify the downloaded tarball.
````

If there are not many instances of this error, I think we should audit and patch existing packages with integrity hashes or disabling this feature for those node packages.
