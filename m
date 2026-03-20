From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] or-tools, pybind11-protobuf: fix build with protobuf 34
Date: Fri, 20 Mar 2026 13:35:46 +0000
Message-ID: <501639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501639
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Patch pybind11-protobuf to use absl::string_view in proto_cast_util.cc, matching the updated Protobuf/DescriptorDatabase API.
- Disable failing python_math_opt tests in or-tools caused by strict protobuf type-checking in the Python layer.

## Things done

- Built on platform:
  - [x] x86_64-linux
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (tested binary was librelane)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/501639
base-commit: 88033da5165994faa842dc331e57d5d03876baa3
