From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.5.0 -> 9.5.1; vtkWithQt5: drop
Date: Tue, 16 Sep 2025 16:45:33 +0000
Message-ID: <440560.c3299570302@nixpkgs.nixlore.dev>
In-Reply-To: <440560@nixpkgs.nixlore.dev>
References: <440560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440560#issuecomment-3299570302
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @bcdarwin dipy failed after version upgrade 1.8.2 -> 1.9.0. 
cc @fab expliot failed due to its overrided dependency python3Packages.cmd2 failed.

all failure are related to recent python bulk upgrade. safe to upgrade vtk.
