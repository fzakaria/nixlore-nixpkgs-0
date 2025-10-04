From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Geary (GNOME): No message window, unable to read contents of email
Date: Sat, 04 Oct 2025 11:42:29 +0000
Message-ID: <448466.c3368153142@nixpkgs.nixlore.dev>
In-Reply-To: <448466@nixpkgs.nixlore.dev>
References: <448466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448466#issuecomment-3368153142
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are some similar issues upstream, unfortunately it is not very active: https://gitlab.gnome.org/GNOME/geary/-/issues/1672

Does that happen for all e-mails or only some of them? Does clicking on a different e-mail and then back fix that?

Try killing Geary and starting it in terminal. Are there any relevant warnings? You can try with `--debug` flag as per https://wiki.gnome.org/Apps/Geary/FAQ#Troubleshooting

You could also try checking if the widget contains the body using [GTK inspector](https://docs.gtk.org/gtk3/running.html#interactive-debugging).
