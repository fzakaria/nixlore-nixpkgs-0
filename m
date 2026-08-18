From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] vscode-extensions.ocamlpro.superbol: init at 1.0.0
Date: Tue, 18 Aug 2026 15:44:34 +0000
Message-ID: <553241.rc3805654573@nixpkgs.nixlore.dev>
In-Reply-To: <553241.patch.89b6c3a4afa3@nixpkgs.nixlore.dev>
References: <553241@nixpkgs.nixlore.dev> <553241.patch.89b6c3a4afa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553241#discussion_r3805654573
X-GitHub-Login: lucasew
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

Does It really need this whitespace padding?
