From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unifi: standalone version is EOL
Date: Tue, 06 Oct 2026 18:56:36 +0000
Message-ID: <570927.c6023298828@nixpkgs.nixlore.dev>
In-Reply-To: <570927@nixpkgs.nixlore.dev>
References: <570927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570927#issuecomment-6023298828
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's unfortunate :-//

I switched to MikroTik some time ago, so I can't really validate and maintain that other approach, although it does look very promising (this `virtualisation.oci-containers.containers` thingie you posted).

I'll keep this thread open for a while to let others chime in - if nobody steps up, I'll go ahead and submit a commit that depreciates unifi in nixpkgs without any replacement (I suppose an eval warning is going to be good enough for now, no need to actually delete the package yet imo).
