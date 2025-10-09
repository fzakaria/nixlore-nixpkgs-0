From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Thu, 09 Oct 2025 14:48:36 +0000
Message-ID: <449925.c3386202510@nixpkgs.nixlore.dev>
In-Reply-To: <449925@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#issuecomment-3386202510
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> raspinfo tries to run a bunch of stuff (after adding bashNonInteractive to buildInputs, allowing the shebang to be patched):

Hm maybe just not package that utility? Seems pretty raspbian-specific since if you are running NixOS on your pi then you may not be using sudo or apt.
