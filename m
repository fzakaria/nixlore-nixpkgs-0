From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rubyPackages_3_3.nokogiri
Date: Sat, 11 Oct 2025 21:24:50 +0000
Message-ID: <449970.c3393668100@nixpkgs.nixlore.dev>
In-Reply-To: <449970@nixpkgs.nixlore.dev>
References: <449970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449970#issuecomment-3393668100
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bit research. Looks like it's a known and repeating thing.

Maybe the platforms for some Ruby gems changed or there's an issue somewhere within a build system, but it's hard to guess without having access to a Mac system.

https://stackoverflow.com/questions/72036588/ruby-gem-nokogiri-version-1-12-5-install-error-gumbo-h-file-not-found
https://forums.gentoo.org/viewtopic-p-8870257.html?sid=697d5289f530c0c3992653527a7e9d0d
https://groups.google.com/g/nokogiri-talk/c/KP5fjvXaOS8
https://bugs.gentoo.org/947917
