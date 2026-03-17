From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vcs2l: init at 1.1.7. vcstool: drop
Date: Tue, 17 Mar 2026 21:54:58 +0000
Message-ID: <499630.c4078221813@nixpkgs.nixlore.dev>
In-Reply-To: <499630@nixpkgs.nixlore.dev>
References: <499630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499630#issuecomment-4078221813
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hatch01 that's a good point, I'd do the reverse though. First add the package and then remove vcstool and add the throw so that every commit keeps nixpkgs in a good state.
