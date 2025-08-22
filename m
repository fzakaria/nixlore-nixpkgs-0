From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] cudaPackages_{11,12_0,12_1,12_2,12_3,12_4,12_5}: drop
Date: Fri, 22 Aug 2025 13:35:27 +0000
Message-ID: <434827.c3214408113@nixpkgs.nixlore.dev>
In-Reply-To: <434827@nixpkgs.nixlore.dev>
References: <434827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434827#issuecomment-3214408113
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with changes in 348dce4 both `cudaPackages_12.cutensor` and `python312Packages.cupy` build (or rather they do not trigger a rebuild because they are unchanged and cached)
