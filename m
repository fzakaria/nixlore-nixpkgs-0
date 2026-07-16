From: "umbrageodotus" <umbrageodotus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper drops TZDIR causing applications to fail to parse time zone
Date: Thu, 16 Jul 2026 07:37:36 +0000
Message-ID: <526193.c4989364606@nixpkgs.nixlore.dev>
In-Reply-To: <526193@nixpkgs.nixlore.dev>
References: <526193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526193#issuecomment-4989364606
X-GitHub-Login: umbrageodotus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, this is the proper way to get real-time scheduler permissions on a modern Linux desktop, it's what pipewire or your browser uses.

I **know** it's the proper way. That isn't the discussion right here, I'm asking if that's more than a workaround for the sandbox altering/clearing with TZDIR (which it isn't, that is the real issue to fix here).

Also, I've mentioned it to @ErrorNoInternet way back via discord, we both agreed it's done this way because vaxry literally hates DBus with a fiery passion (check his blog)
