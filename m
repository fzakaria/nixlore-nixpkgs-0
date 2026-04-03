From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: make ldac decoding opt-in
Date: Fri, 03 Apr 2026 07:42:02 +0000
Message-ID: <506221.c4182355340@nixpkgs.nixlore.dev>
In-Reply-To: <506221@nixpkgs.nixlore.dev>
References: <506221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506221#issuecomment-4182355340
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overwriting should be trivial with `services.pipewire.package`, you don't need the library bits to be aware of the codecs.
