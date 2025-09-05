From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk-dicom: init at 0.8.17
Date: Fri, 05 Sep 2025 09:28:07 +0000
Message-ID: <440340.c3257696308@nixpkgs.nixlore.dev>
In-Reply-To: <440340@nixpkgs.nixlore.dev>
References: <440340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440340#issuecomment-3257696308
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has [such check](https://github.com/eidelen/DicomToMesh/blob/dd8e4653b49ddd099957285a6e05332a00282eaa/lib/CMakeLists.txt#L19-L40) so it wouldn't be possible to use external vtk-dicom without patching it.
