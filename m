From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Wed, 15 Jul 2026 21:36:52 +0000
Message-ID: <540863.c4985500266@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4985500266
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260715213652.hbyBjr35SO9K5sqGGzMJzXJEgIN3iAjroXlOZ1MvVCo@z>

i _think_ @roberth's concerns at least could be addressed by having distinct generic references to the raw vs implemented versions of the services.
i'll await #540857 first tho, as it seems blocking for test purposes.
