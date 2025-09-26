From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/podman: Create user `containers`
Date: Fri, 26 Sep 2025 00:25:18 +0000
Message-ID: <444449.c3336342594@nixpkgs.nixlore.dev>
In-Reply-To: <444449@nixpkgs.nixlore.dev>
References: <444449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444449#issuecomment-3336342594
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SebTM My intention is not to make it the default (my snarky "it's the best way" may wrongly hint to that, though). By introducing the `containers` user by default, I just want to achieve that rootful podman with `--userns=auto` *works at all* under NixOS without manual intervention.
