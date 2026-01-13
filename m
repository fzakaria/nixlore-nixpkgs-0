From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librttopo: change src to gitlab mirror
Date: Tue, 13 Jan 2026 12:41:55 +0000
Message-ID: <478160.c3744141737@nixpkgs.nixlore.dev>
In-Reply-To: <478160@nixpkgs.nixlore.dev>
References: <478160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478160#issuecomment-3744141737
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One issue is that `src` should be 

```
  src = fetchFromGitea {
    domain = "gitea.osgeo.org";
    owner = "rttopo";
    repo = "librttopo";
    rev = "librttopo-${version}";
    sha256 = "0h7lzlkn9g4xky6h81ndy0aa6dxz8wb6rnl8v3987jy1i6pr072p";
  };

```

but it doesn't fix the issue.
