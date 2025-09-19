From: "MultisampledNight" <MultisampledNight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualisation: add sharedDirectories.<name>.readOnly option
Date: Fri, 19 Sep 2025 04:29:08 +0000
Message-ID: <444210.c3310510522@nixpkgs.nixlore.dev>
In-Reply-To: <444210@nixpkgs.nixlore.dev>
References: <444210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444210#issuecomment-3310510522
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I add a dedicated test for ensuring that the guest trying to write to a readonly share does not impact the host?
