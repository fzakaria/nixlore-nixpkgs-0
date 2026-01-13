From: "Ind-E" <Ind-E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Tue, 13 Jan 2026 21:43:49 +0000
Message-ID: <479811.c3746704319@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-3746704319
X-GitHub-Login: Ind-E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason this is using the AppImage release rather than building from source? It looks like a completely normal rust application that happens to use the same UI framework as zed-editor.

I tried that originally, but ran into problems with it trying to download and run dynamically linked java executables for different minecraft versions/modloaders. I wouldn’t know where to start with fixing that.
