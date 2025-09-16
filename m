From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.5.0 -> 9.5.1; vtkWithQt5: drop
Date: Tue, 16 Sep 2025 23:56:59 +0000
Message-ID: <440560.c3300707812@nixpkgs.nixlore.dev>
In-Reply-To: <440560@nixpkgs.nixlore.dev>
References: <440560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440560#issuecomment-3300707812
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only potential issue I can see is this will break eval for anyone setting qtVersion, but not sure how committed we should be to API stability here, otherwise LGTM.

Thanks for review. 
By searching github, i guess no downstream project explicitly use `qtVersion` .
https://github.com/search?q=vtk+qtVersion+language%3Anix&type=code
