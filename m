From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12_9: switch to libxml2_13 that has patches for 5 CVEs
Date: Wed, 20 Aug 2025 10:06:20 +0000
Message-ID: <434331.c3205332969@nixpkgs.nixlore.dev>
In-Reply-To: <434331@nixpkgs.nixlore.dev>
References: <434331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434331#issuecomment-3205332969
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think a backport is needed, the libxml2 dependency was added in d697bfcf7b202271c97c1b616829383fcfa37356 which is not on release-25.05
