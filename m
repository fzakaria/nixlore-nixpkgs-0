From: "lunrox-luna" <lunrox-luna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: "Can't open Firefox because a copy of Firefox is already open" error when running on MacOS Golden Gate Developer Beta 2+
Date: Sun, 12 Jul 2026 03:06:43 +0000
Message-ID: <535123.c4949735922@nixpkgs.nixlore.dev>
In-Reply-To: <535123@nixpkgs.nixlore.dev>
References: <535123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535123#issuecomment-4949735922
X-GitHub-Login: lunrox-luna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does work! The issue is, I think the app needs to ask to access files for this new policy - full disk access doesn't seem to work. There seems to be a few tabs under Privacy & Security relating to this.

https://github.com/user-attachments/assets/c6209866-a472-4459-bb61-6bea9c017b36

https://github.com/user-attachments/assets/af327eaf-9af0-4f0d-bf28-8577426df9d9

As you can see there is no way to add an application there

Confirmed this with Beta 2 and Beta 3, can also confirm it is not specific to the initial computer used as I have replicated this with a 2021 MacBook Pro 14"
