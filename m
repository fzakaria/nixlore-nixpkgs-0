From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xmlschema: 4.1.0 -> 4.2.0
Date: Tue, 11 Nov 2025 16:43:04 +0000
Message-ID: <452743.c3517810385@nixpkgs.nixlore.dev>
In-Reply-To: <452743@nixpkgs.nixlore.dev>
References: <452743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452743#issuecomment-3517810385
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452743`
Commit: `ea9c00b162c441f9ab41f004a1ddc82b5c5c2002`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- freecad
- python312Packages.ifcopenshell
- python313Packages.ifcopenshell

  :white_check_mark: 86 packages built:

- cve-bin-tool
- cve-bin-tool.dist
- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- glasgow
- glasgow.dist
- home-assistant-component-tests.fints
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-plugins.synapse-http-antispam
- matrix-synapse-plugins.synapse-http-antispam.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- pretix
- pretix-banktool
- pretix-banktool.dist
- pretix.dist
- python312Packages.amaranth
- python312Packages.amaranth-boards
- python312Packages.amaranth-boards.dist
- python312Packages.amaranth-soc
- python312Packages.amaranth-soc.dist
- python312Packages.amaranth.dist
- python312Packages.cynthion
- python312Packages.cynthion.dist
- python312Packages.fints
- python312Packages.fints.dist
- python312Packages.lib4sbom
- python312Packages.lib4sbom.dist
- python312Packages.lib4vex
- python312Packages.lib4vex.dist
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python312Packages.reqif
- python312Packages.reqif.dist
- python312Packages.sbom2dot
- python312Packages.sbom2dot.dist
- python312Packages.sbom4files
- python312Packages.sbom4files.dist
- python312Packages.sepaxml
- python312Packages.sepaxml.dist
- python312Packages.xmlschema
- python312Packages.xmlschema.dist
- python313Packages.amaranth
- python313Packages.amaranth-boards
- python313Packages.amaranth-boards.dist
- python313Packages.amaranth-soc
- python313Packages.amaranth-soc.dist
- python313Packages.amaranth.dist
- python313Packages.fints
- python313Packages.fints.dist
- python313Packages.lib4sbom
- python313Packages.lib4sbom.dist
- python313Packages.lib4vex
- python313Packages.lib4vex.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist
- python313Packages.reqif
- python313Packages.reqif.dist
- sbom2dot (python313Packages.sbom2dot)
- sbom2dot.dist (python313Packages.sbom2dot.dist)
- python313Packages.sbom4files
- python313Packages.sbom4files.dist
- python313Packages.sepaxml
- python313Packages.sepaxml.dist
- python313Packages.xmlschema
- python313Packages.xmlschema.dist
- saldo
- sbom4files
- sbom4files.dist
- sbom4python
- sbom4python.dist
- sby
- strictdoc
- strictdoc.dist

---

Error logs: `x86_64-linux`

python312Packages.ifcopenshell
<pre>compilation terminated.
make[2]: *** [CMakeFiles/geometry_kernel_cgal.dir/build.make:93: CMakeFiles/geometry_kernel_cgal.dir/build/source/src/ifcgeom/kernels/cgal/CgalKernel.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:596: CMakeFiles/geometry_kernel_cgal.dir/all] Error 2
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x2.cpp.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [CMakeFiles/geometry_kernel_cgal_simple.dir/build.make:79: CMakeFiles/geometry_kernel_cgal_simple.dir/build/source/src/ifcgeom/kernels/cgal/CgalConversionResult.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:628: CMakeFiles/geometry_kernel_cgal_simple.dir/all] Error 2
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x2-schema.cpp.o
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3.cpp.o
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3-schema.cpp.o
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_tc1.cpp.o
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_tc1-schema.cpp.o
[  8%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_add1.cpp.o
[  8%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_add1-schema.cpp.o
[  8%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_add2.cpp.o
[  8%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_add2-schema.cpp.o
[  8%] Linking CXX shared library libIfcParse.so
[  8%] Built target IfcParse
make: *** [Makefile:156: all] Error 2</pre>

python313Packages.ifcopenshell
<pre>make[1]: *** [CMakeFiles/Makefile2:596: CMakeFiles/geometry_kernel_cgal.dir/all] Error 2
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x1-schema.cpp.o
g++: fatal error: Killed signal terminated program cc1plus
compilation terminated.
make[2]: *** [CMakeFiles/geometry_kernel_cgal_simple.dir/build.make:93: CMakeFiles/geometry_kernel_cgal_simple.dir/build/source/src/ifcgeom/kernels/cgal/CgalKernel.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x2.cpp.o
make[1]: *** [CMakeFiles/Makefile2:628: CMakeFiles/geometry_kernel_cgal_simple.dir/all] Error 2
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x2-schema.cpp.o
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3.cpp.o
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3-schema.cpp.o
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_tc1.cpp.o
[  7%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_tc1-schema.cpp.o
[  8%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_add1.cpp.o
[  8%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_add1-schema.cpp.o
[  8%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_add2.cpp.o
[  8%] Building CXX object CMakeFiles/IfcParse.dir/build/source/src/ifcparse/Ifc4x3_add2-schema.cpp.o
[  8%] Linking CXX shared library libIfcParse.so
[  8%] Built target IfcParse
make: *** [Makefile:156: all] Error 2</pre>
