From: "Barbe-R0usse" <Barbe-R0usse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: floorp: unable to use webauthn with security keys
Date: Tue, 25 Mar 2025 08:53:05 +0000
Message-ID: <315448.c2750533989@nixpkgs.nixlore.dev>
In-Reply-To: <315448@nixpkgs.nixlore.dev>
References: <315448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315448#issuecomment-2750533989
X-GitHub-Login: Barbe-R0usse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, any update on this topic ? 
I would like to use WebAuthn with my Android Lockscreen and it doesn't work.
I've tried with vanilla Firefox and I received the WebAuthn request on my phone.

Edit : Nevermind. Fixed it by modifying security.webauthn.show_ms_settings_link to true in about:config
