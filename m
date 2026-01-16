From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] minimal-bootstrap: Hook up with stdenv
Date: Fri, 16 Jan 2026 08:31:28 +0000
Message-ID: <479322.c3758759686@nixpkgs.nixlore.dev>
In-Reply-To: <479322@nixpkgs.nixlore.dev>
References: <479322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479322#issuecomment-3758759686
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the test previously passed because bootstrapTools had all tools in the same `${bootstrapTools}/bin/` directory. Since this is no longer true for minimal-bootstrap, `bash` was no longer in PATH and then patchShebangs would fail to patch the shebang. Might be wrong.
