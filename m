From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Navidrome: music folder requres admin / sudo to write into
Date: Mon, 11 May 2026 13:24:02 +0000
Message-ID: <518944.c4421102529@nixpkgs.nixlore.dev>
In-Reply-To: <518944@nixpkgs.nixlore.dev>
References: <518944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/518944#issuecomment-4421102529
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MoltenMonster the default navidrome user is in group navidrome. I'm not sure this is a bug, instead your navidrome user doesn't have access to your files. I would suggest adding the navidrome user to a group your user is in and chown'ing the dir to the shared group. (Ensuring that the files are group readable). 

Is that out of line with your expectations?
