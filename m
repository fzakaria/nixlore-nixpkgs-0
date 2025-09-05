From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk-dicom: init at 0.8.17
Date: Fri, 05 Sep 2025 09:21:19 +0000
Message-ID: <440340.c3257676425@nixpkgs.nixlore.dev>
In-Reply-To: <440340@nixpkgs.nixlore.dev>
References: <440340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440340#issuecomment-3257676425
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does vtk find vtk-dicom in this case? I used it for https://github.com/eidelen/DicomToMesh which required vtk built with vtk-dicom. From the readme:

> If you use VTK 6, 7 or 8, you have to build vtk-dicom separately. From on VTK 9, vtk-dicom is part of the vtk project - you can enable the corresponding module when building VTK

So it could be that debian just doesn't have fresh VTK, which looks like the case from https://sources.debian.org/src/vtk
