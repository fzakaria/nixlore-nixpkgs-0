From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: 9.5.0 -> 9.5.1; vtkWithQt5: drop
Date: Tue, 16 Sep 2025 23:41:37 +0000
Message-ID: <440560.r3232010998@nixpkgs.nixlore.dev>
In-Reply-To: <440560@nixpkgs.nixlore.dev>
References: <440560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440560#pullrequestreview-3232010998
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Only potential issue I can see is this will break eval for anyone setting `qtVersion`, but not sure how committed we should be to API stability here, otherwise LGTM.

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
