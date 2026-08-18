From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 16:02:27 +0000
Message-ID: <553241.rc3805799811@nixpkgs.nixlore.dev>
In-Reply-To: <553241.rc3805654573@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.rc3805654573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3805799811
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucobol/hello.cbl b/pkgs/by-name/gn/gnucobol/hello.cbl
> @@ -0,0 +1,6 @@
> +       IDENTIFICATION DIVISION.
> +       PROGRAM-ID. HELLO.
> +
> +       PROCEDURE DIVISION.
> +       DISPLAY "Hello, COBOL!".
> +       STOP RUN.

Yes, this is pretty important with Cobol code. This is correctly formatted afaik. 6 columns for numbers (line numbers), one for comment `*`, and then code can start. Some compilers can do without this, I think, not sure about gnucobol though.
