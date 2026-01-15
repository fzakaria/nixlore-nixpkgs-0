From: "Ind-E" <Ind-E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pandoralauncher: init at 2.7.3
Date: Thu, 15 Jan 2026 02:37:29 +0000
Message-ID: <479811.c3752609573@nixpkgs.nixlore.dev>
In-Reply-To: <479811@nixpkgs.nixlore.dev>
References: <479811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479811#issuecomment-3752609573
X-GitHub-Login: Ind-E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice before, but as of version 2.5.0, pandora launcher allows you to override the path to the java binary, making it usable on nixos. I've made an attempt to build the rust package, but I'm running into some issues with graphics libraries. (I don't really know what I'm doing). The crate builds, but I get the following error when running a minecraft installation:
https://github.com/user-attachments/assets/59cfd8a8-c16c-498b-9d1e-e54e82e87487
It seems like the maintainer is open to adding an environment variable to make bundling a java installation easier (I think?), so maybe we wait on that for now?
