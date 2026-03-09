From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{protoletariat,kicad-python}: fix build
Date: Mon, 09 Mar 2026 03:03:36 +0000
Message-ID: <498079.c4020781981@nixpkgs.nixlore.dev>
In-Reply-To: <498079@nixpkgs.nixlore.dev>
References: <498079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498079#issuecomment-4020781981
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498079`
Commit: `357e3dad1d884d53f025efacaf7109dc6dc68f44`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- python313Packages.kicad-python
- python313Packages.kicad-python.dist
- python314Packages.atopile
- python314Packages.atopile.dist
- python314Packages.kicad-python
- python314Packages.kicad-python.dist

  :white_check_mark: 8 packages built:

- python313Packages.mypy-protobuf_3_6
- python313Packages.mypy-protobuf_3_6.dist
- python313Packages.protoletariat
- python313Packages.protoletariat.dist
- python314Packages.mypy-protobuf_3_6
- python314Packages.mypy-protobuf_3_6.dist
- python314Packages.protoletariat
- python314Packages.protoletariat.dist

---

Error logs: `x86_64-linux`

python313Packages.kicad-python
<pre>Writing mypy to board/board_types_pb2.pyi
Writing mypy to board/board_pb2.pyi
Writing mypy to board/board_commands_pb2.pyi
Writing mypy to schematic/schematic_types_pb2.pyi
Writing mypy to schematic/schematic_commands_pb2.pyi
Writing mypy to common/envelope_pb2.pyi
Writing mypy to common/types/project_settings_pb2.pyi
Writing mypy to common/types/base_types_pb2.pyi
Writing mypy to common/types/enums_pb2.pyi
Writing mypy to common/commands/editor_commands_pb2.pyi
Writing mypy to common/commands/base_commands_pb2.pyi
Writing mypy to common/commands/project_commands_pb2.pyi
Post-processing with protoletariat...
fatal: not a git repository (or any of the parent directories): .git
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
        mypy-protobuf==3.6.*</pre>

python314Packages.kicad-python
<pre>Writing mypy to board/board_types_pb2.pyi
Writing mypy to board/board_commands_pb2.pyi
Writing mypy to board/board_pb2.pyi
Writing mypy to schematic/schematic_commands_pb2.pyi
Writing mypy to schematic/schematic_types_pb2.pyi
Writing mypy to common/envelope_pb2.pyi
Writing mypy to common/types/project_settings_pb2.pyi
Writing mypy to common/types/base_types_pb2.pyi
Writing mypy to common/types/enums_pb2.pyi
Writing mypy to common/commands/base_commands_pb2.pyi
Writing mypy to common/commands/project_commands_pb2.pyi
Writing mypy to common/commands/editor_commands_pb2.pyi
Post-processing with protoletariat...
fatal: not a git repository (or any of the parent directories): .git
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
        mypy-protobuf==3.6.*</pre>
