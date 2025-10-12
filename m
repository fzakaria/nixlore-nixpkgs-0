From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raspi-utils: init at 0-unstable-2025-10-02
Date: Sun, 12 Oct 2025 22:19:33 +0000
Message-ID: <449925.c3395417878@nixpkgs.nixlore.dev>
In-Reply-To: <449925@nixpkgs.nixlore.dev>
References: <449925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449925#issuecomment-3395417878
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it possible to defer to the $out path inside replaceVars somehow?

No, but you can use `placeholder "out"`
