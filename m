From: "8Vinso8" <8Vinso8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] throne: 1.2.2 -> 1.2.4
Date: Sun, 20 Sep 2026 22:43:46 +0000
Message-ID: <550661.c5753210991@nixpkgs.nixlore.dev>
In-Reply-To: <550661@nixpkgs.nixlore.dev>
References: <550661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550661#issuecomment-5753210991
X-GitHub-Login: 8Vinso8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i change my theme style to kvantum then Throne doesnt launch with: 'Throne' terminated by signal SIGSEGV (Address boundary error)
1.2.2 works fine with it, theme is applied correctly. I assume this is because of qt version mismatch since its a pr or something. i use it like this:
`nixpkgs.overlays = [
   (final: prev: {
     throne = inputs.nixpkgs-throne.legacyPackages.${prev.system}.throne;
   })
 ];`
Also both 1.2.2 and this pr show monochrome emojis instead of system noto fonts emoji color, while other qt apps like qbittorrent show them colored.
Throne:
https://github.com/user-attachments/assets/2b39d859-64a5-473a-9ab9-fc21128ac159
Qbittorrent:
https://github.com/user-attachments/assets/e85a6f4f-baa7-44bc-a358-cf694cfb97cc
