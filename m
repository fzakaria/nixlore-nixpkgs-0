From: "offsetcyan" <offsetcyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang-language-platform: update script with OTP version support
Date: Sun, 10 Aug 2025 21:55:54 +0000
Message-ID: <432544.c3172918394@nixpkgs.nixlore.dev>
In-Reply-To: <432544@nixpkgs.nixlore.dev>
References: <432544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432544#issuecomment-3172918394
X-GitHub-Login: offsetcyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@phanirithvij should work now.
```bash
[ofc@cognac:~/src/nixpkgs/pkgs/by-name/er/erlang-language-platform]$ nix-shell -p '(callPackage ./package.nix {})' --pure
fetching path input 'path:/nix/store/h15y13p2w17dhpiyh8pk42v1k4c38a0h-source'

[nix-shell:~/src/nixpkgs/pkgs/by-name/er/erlang-language-platform]$ elp
Usage: [--log-file LOG_FILE] [--erl ERL] [--escript ESCRIPT] [--no-log-buffering] [--no-buck-generated] [COMMAND ...]

Available options:
        --log-file <LOG_FILE>
        --erl <ERL>
        --escript <ESCRIPT>
        --no-log-buffering
        --no-buck-generated    When using buck, do not invoke a build step for generated files.
    -h, --help                 Prints help information

Available commands:
    eqwalize              Eqwalize specified module
    eqwalize-all          Eqwalize all opted-in modules in a project
    eqwalize-app          Eqwalize all opted-in modules in specified application
    eqwalize-target       Eqwalize all opted-in modules in specified buck target
    dialyze-all           Run Dialyzer on the whole project by shelling out to a `dialyzer-run` tool on the path to do the legwork.
    lint                  Parse files in project and emit diagnostics, optionally apply fixes.
    server                Run lsp server
    generate-completions  Generate shell completions
    parse-all             Dump ast for all files in a project for specified rebar.config file
    parse-elp             Tree-sitter parse all files in a project for specified rebar.config file
    build-info            Generate build info JSON file
    version               Print version
    shell                 Starts an interactive ELP shell
    eqwalize-stats        Return statistics about code quality for eqWAlizer
    explain               Explain a diagnostic code
    project-info          Generate project info file
    glean                 Glean indexer
    config                Dump a JSON config stanza suitable for use in VS Code project.json
```
