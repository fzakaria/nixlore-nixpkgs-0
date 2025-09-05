From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk-dicom: init at 0.8.17
Date: Fri, 05 Sep 2025 09:41:13 +0000
Message-ID: <440340.c3257731545@nixpkgs.nixlore.dev>
In-Reply-To: <440340@nixpkgs.nixlore.dev>
References: <440340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440340#issuecomment-3257731545
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It has [such check](https://github.com/eidelen/DicomToMesh/blob/dd8e4653b49ddd099957285a6e05332a00282eaa/lib/CMakeLists.txt#L19-L40) so it wouldn't be possible to use external vtk-dicom without patching it.

If you want to package DicomToMesh, just patch the cmake logical to use find_package( DICOM REQUIRED ) based on vtk-dicom.
