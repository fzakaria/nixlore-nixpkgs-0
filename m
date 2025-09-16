From: "DerHalbGrieche" <DerHalbGrieche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bambu-studio: crash when login to bambu lab cloud
Date: Tue, 16 Sep 2025 18:21:24 +0000
Message-ID: <440951.c3299863933@nixpkgs.nixlore.dev>
In-Reply-To: <440951@nixpkgs.nixlore.dev>
References: <440951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440951#issuecomment-3299863933
X-GitHub-Login: DerHalbGrieche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Even though this may not be a real solution for some: I wanted to state that I switched to orca-slicer for now, as it supports bambu lab printers to the same degree as bambu-studio
> 
> Only on lan mode right ?

No, weirdly enough, it supports the network plugin from bambu

I have tested a little bit and it seems the issue lies in the integration of the same network plugin into bambu studio, but it works in orca just fine. You can use all the cloud features.
