From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unityhub: add p7zip as dependency to allow Unity Hub to extract Windows Build Support
Date: Mon, 16 Mar 2026 20:44:07 +0000
Message-ID: <500431.c4070485725@nixpkgs.nixlore.dev>
In-Reply-To: <500431@nixpkgs.nixlore.dev>
References: <500431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500431#issuecomment-4070485725
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fail to see why they shouldnt be used here. They are not marked as deprecated in the nix package sense, they are not broken atm either, and they are a hard requirement to run any of the 2017 and 2018 versions of Unity. They are literally non functional without. 
And with nix packaging things, adding them here would not affect any other program on the system. 

So upsides of adding them: 2 entire versions of Unity work, which they wont without
Downsides of adding them: We use old deprecated software to make it possible to run the old deprecated software. Which theoretically could mean the packages get removed at some point.

I personally believe making everything function out of the box is way more important than keeping the dependencies modern or minimal. If people have to add dependencies themselves to get everything to function, i would consider it a broken package.
