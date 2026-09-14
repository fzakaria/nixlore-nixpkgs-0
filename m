From: "lineargraph" <lineargraph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schildi-revenge: 26.08.08-1 -> 26.09.12
Date: Mon, 14 Sep 2026 21:17:38 +0000
Message-ID: <563338.c5670936938@nixpkgs.nixlore.dev>
In-Reply-To: <563338@nixpkgs.nixlore.dev>
References: <563338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563338#issuecomment-5670936938
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

small sidenote regarding the updateScript: ksp requires some ksp specific dependencies (`com.google.devtools.ksp:symbol-processing-aa-embeddable:2.3.11`) which it only adds while configuring the `ksp*` tasks. i dont think there is an easier way to trigger configuration of those tasks without using some init script stuff that i think is easier avoided, so i just run the `ksp*` task for the metadata (therefore requiring its configuration), instead of the one for the actual source which would require the rust matrix-sdk to be built. i am however generally unsure how update scripts work.
