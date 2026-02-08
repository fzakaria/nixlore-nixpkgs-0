From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Sun, 08 Feb 2026 23:44:13 +0000
Message-ID: <486070.c3868574623@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-3868574623
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we can wait for https://github.com/CadQuery/cadquery/issues/1968. I would also prefer generating cadquery-ocp source with pywrap based on opencascad-occt 7.9.3 like @tnytown's work in https://github.com/NixOS/nixpkgs/pull/433247. Vtk/opencascade-occt (Not vtk-full) in nixpkgs does not neccessary have mpi related symbol, it's better we dump the symbol and generate source from vtk/opencascade-occt  in nixpkgs.
The recipe will be much cleaner after we bump opencascade-occt to 7.9.3.
I will open a draft pr relating cadquery-ocp later.
