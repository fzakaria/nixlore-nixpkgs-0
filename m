From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: add vtk-dicom module
Date: Fri, 22 Aug 2025 23:40:56 +0000
Message-ID: <435382.c3215952274@nixpkgs.nixlore.dev>
In-Reply-To: <435382@nixpkgs.nixlore.dev>
References: <435382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435382#issuecomment-3215952274
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will have a try to make vtkDicom a standalone package depend on vtk. c.f. https://sources.debian.org/src/vtk-dicom/0.8.17-1/debian/rules

Sounds good, but are you still OK with this being approved for merge in the meantime? I don't really see any downside to enabling it - it's not disproportionately heavyweight like TBB or Qt support or even like the RTK remote module we enable in ITK.
