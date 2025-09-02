From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: switch to libpq
Date: Tue, 02 Sep 2025 21:29:04 +0000
Message-ID: <439715.c3246843847@nixpkgs.nixlore.dev>
In-Reply-To: <439715@nixpkgs.nixlore.dev>
References: <439715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439715#issuecomment-3246843847
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, i will check if vtk do build with libpq. This pr will also reduce closure size of vtk.
Now VTK_BUILD_ALL_MODULES=ON and vtk has been way too much large for downstream consumer and a burden to hydra CI.
I have plan to reduce closure size of vtk by uncheck modules that rarely need.
