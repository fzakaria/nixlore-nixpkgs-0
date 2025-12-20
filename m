From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencascade-occt: move 404-ing src to github
Date: Sat, 20 Dec 2025 20:29:16 +0000
Message-ID: <472228.c3678091804@nixpkgs.nixlore.dev>
In-Reply-To: <472228@nixpkgs.nixlore.dev>
References: <472228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472228#issuecomment-3678091804
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM overall, however it's strange vtkWithQt6 failed while vtk-full succeeded. vtkWithQt6 is also not failing accroding to hydra-check. Can you put detailed build log of vtkWithQt6 or try rerun nixpkgs-review ?
