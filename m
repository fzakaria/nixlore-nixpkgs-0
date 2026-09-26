From: "Stroopwafe1" <Stroopwafe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grayjay: confirm update url can/should pin `refs/tags/v10`
Date: Sat, 26 Sep 2026 12:14:20 +0000
Message-ID: <479321.c5846182276@nixpkgs.nixlore.dev>
In-Reply-To: <479321@nixpkgs.nixlore.dev>
References: <479321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479321#issuecomment-5846182276
X-GitHub-Login: Stroopwafe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry for commenting on this closed this issue but I don't understand how this has been resolved. What is this maintainers script? Are we supposed to run that / keep our own package.nix for grayjay?
I currently have the flatpak version installed, but want to test if the sandboxing of flatpak is causing issues. But the grayjay package here is still using v10 of the frontend? Wouldn't it be better to have this configurable / overwritable?

------- Edit --------
After taking some time to look everything through, I guess I'm just a bit confused. I do see that the version reported in the UI is the Assembly version for the dotnet, which is set to 10. But then I wonder why the same UI shows 17 for the flatpak version.
I got confused seeing version 10 in the nixos package, when it is actually the correct version but just shown incorrectly. 

That pinned tag in the updateScript and the conversation here made it sound/look like the frontend package was just always installing version 10. But that's on me as a NixOS newbie for not understanding
