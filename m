From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shotcut: Fails to launch
Date: Tue, 23 Jun 2026 15:25:16 +0000
Message-ID: <533958.c4780735056@nixpkgs.nixlore.dev>
In-Reply-To: <533958@nixpkgs.nixlore.dev>
References: <533958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/533958#issuecomment-4780735056
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the bottom of that it should show immediate parents, if Glog only has 1 parent(opencv probably) then that's bad news the closure is clean and points directly to some environment/runtime issue with how things are set on your system. I can guess for days at what it could be but unfortunately the best advice I can give you for this kind of thing is use the flatpak, and my wild shot in the dark on a solution for the system package comes back to Nvidia(Obviously I don't know for sure).
