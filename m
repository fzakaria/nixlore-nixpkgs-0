From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk-dicom: init at 0.8.17
Date: Fri, 05 Sep 2025 14:37:59 +0000
Message-ID: <440340.c3258591017@nixpkgs.nixlore.dev>
In-Reply-To: <440340@nixpkgs.nixlore.dev>
References: <440340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440340#issuecomment-3258591017
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems `vtk-dicom` builds in about 20s, which is quite trivial relative to VTK - is it really worth the extra maintenance complexity to maintain vtk-dicom separately from VTK and then have to patch (probably relatively few, admittedly) depending packages?

Though, I guess not using `find_package(DICOM)` should be considered a bug in upstream packages?
