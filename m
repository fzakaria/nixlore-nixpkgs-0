From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: init at 0.1.8
Date: Tue, 03 Feb 2026 22:16:27 +0000
Message-ID: <486700.c3843963293@nixpkgs.nixlore.dev>
In-Reply-To: <486700@nixpkgs.nixlore.dev>
References: <486700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486700#issuecomment-3843963293
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Im not 100% sure how to properly handle the specific Darwin dependency and i have no apple device to test this with, so if anyone knows how to do it proper or can test it that would be awesome. 

The upstream flake.nix also has a package, it was created while i was working on mine already, the timing of that was certainly something. It adds specific `apple_sdk` stuff, but according to the nixpkgs manual thats legacy stuff that shouldn't be used anymore. Im unsure how the new way is supposed to work, i couldnt find a reference that does anything else than just add thee apple-sdk package to buildInputs, so i did that. But the old way seems to be more granular, so i thought there might be an equivalent now as well. 
If i missed something, let me know and i will happily fix/edit this.
