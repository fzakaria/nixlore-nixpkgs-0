From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librttopo: change src to gitlab mirror
Date: Tue, 13 Jan 2026 12:44:31 +0000
Message-ID: <478160.c3744161039@nixpkgs.nixlore.dev>
In-Reply-To: <478160@nixpkgs.nixlore.dev>
References: <478160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478160#issuecomment-3744161039
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is most probably caused by disabled source archives in `gitea.osgeo.org`.

It was done by this change:
```
cdf43d65 (Laurențiu Nicola 2025-03-26 19:47:38 +0200  23) DISABLE_DOWNLOAD_SOURCE_ARCHIVES = true
```
