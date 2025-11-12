From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot: TLS handshake fails, not allowing AssetLib use
Date: Wed, 12 Nov 2025 08:38:07 +0000
Message-ID: <454608.c3520680613@nixpkgs.nixlore.dev>
In-Reply-To: <454608@nixpkgs.nixlore.dev>
References: <454608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454608#issuecomment-3520680613
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using 4.5.1-stable I tried editing  .config/godot/editor_settings-4.5.tres but Godot kept resetting the value to "False". I was able to successfully modify the setting through Editor Settings->Network->TLS. Setting it to an empty string rather than False worked perfectly.
