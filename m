From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/pipewire: pulseaudio socket owned by wrong group when systemWide = true
Date: Tue, 02 Dec 2025 07:00:05 +0000
Message-ID: <466987.c3600490742@nixpkgs.nixlore.dev>
In-Reply-To: <466987@nixpkgs.nixlore.dev>
References: <466987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/466987#issuecomment-3600490742
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will open an issue upstream then!

EDIT: This is actually more complicated than I thought. I thought that most distros just used a single `audio` group to control access to audio devices but it looks like this isn't actually an upstream thing for either pulse or pipewire. I'll modify this in my own config but I don't think I will actually open any upstream issues.
