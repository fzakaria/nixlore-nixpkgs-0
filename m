From: "nikableh" <nikableh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Brave: Some text is not rendering
Date: Fri, 14 Nov 2025 13:07:53 +0000
Message-ID: <459131.c3532649428@nixpkgs.nixlore.dev>
In-Reply-To: <459131@nixpkgs.nixlore.dev>
References: <459131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459131#issuecomment-3532649428
X-GitHub-Login: nikableh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect that brave flatpak and .deb(on Mint) would have broken rendering too

I've just tested `Chromium` version `142.0.7444.162` from flathub.
```
flatpak install flathub org.chromium.Chromium
flatpak run org.chromium.Chromium
```
Can confirm that there are indeed issues with rendering the text.

https://github.com/user-attachments/assets/a9257660-2d05-40de-b135-1ab4617b2ae8
