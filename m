From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux/common-config: enable CDEV and NOIOMMU for VFIO
Date: Wed, 22 Oct 2025 15:09:10 +0000
Message-ID: <452951.c3432904346@nixpkgs.nixlore.dev>
In-Reply-To: <452951@nixpkgs.nixlore.dev>
References: <452951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452951#issuecomment-3432904346
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@THS-on fyi these options don't exist on 6.1 and older, breaking their linux-config build. Fixed in https://github.com/NixOS/nixpkgs/pull/454552/commits/bc693cf4b9083d97d49f4b398fe454e177ab6776.
