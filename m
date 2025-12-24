From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.libnvvm: broken - but existits in nvcc
Date: Wed, 24 Dec 2025 16:52:46 +0000
Message-ID: <472439.c3690241100@nixpkgs.nixlore.dev>
In-Reply-To: <472439@nixpkgs.nixlore.dev>
References: <472439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472439#issuecomment-3690241100
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. @ConnorBaker will be more familiar with this issue than I am. But `cudaPackages.libnvvm` is not "marked as broken". Its `meta.platforms` is empty which might be a consequence of the redist files content...
