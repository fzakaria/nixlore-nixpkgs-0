From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mezura: init at 3.4.0
Date: Fri, 13 Nov 2026 06:39:31 +0000
Message-ID: <587531.c6846130135@nixpkgs.nixlore.dev>
In-Reply-To: <587531@nixpkgs.nixlore.dev>
References: <587531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587531#issuecomment-6846130135
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two sample outputs from runs on this branch. The second mode is something I have been looking for in so many other line counters, this is 95% of the time what I want.

`nix run .#mezura`
`
v3.4.0

Analyzing targets...
55,491 files found. 47,482 of interest. 0 excluded.

Parsing files...
ok

58 generated files were left out of the counts. Run with '--count-generated' to include them.
'--show-skipped' lists them.

Details.

Language (41)       Files %          ↓ Lines %             Code %       Comments %         Extra       Size
───────────────────────────────────────────────────────────────────────────────────────────────────────────
Nix                45,293 95.5%    3,680,370 95.8%    2,603,192 70.7%    138,678 3.77%   938,500    96.2 MB
Shell               1,269 2.68%       64,026 1.67%       42,381 66.2%      7,666 12.0%    13,979     2.1 MB
Python                321 0.68%       59,721 1.55%       43,503 72.8%      2,799 4.69%    13,419     2.0 MB

Rust                   41 0.09%        7,946 0.21%        4,944 62.2%        617 7.76%     2,385   275.5 KB
 └─ tests               9 22.0%          918 11.6%          609 66.3%         20 2.18%       289    30.3 KB

Perl                   19 0.04%        5,183 0.13%        3,253 62.8%        493 9.51%     1,437   165.0 KB
C                      85 0.18%        4,780 0.12%        3,121 65.3%        288 6.03%     1,371   142.7 KB
TypeScript             28 0.06%        4,456 0.12%        2,913 65.4%        361 8.10%     1,182   142.7 KB
Ruby                  147 0.31%        4,230 0.11%        3,004 71.0%        477 11.3%       749   141.4 KB
JavaScript             24 0.05%        1,865 0.05%        1,320 70.8%        105 5.63%       440    82.0 KB
Haskell                 9 0.02%        1,071 0.03%          735 68.6%        130 12.1%       206    41.9 KB
C++                    15 0.03%        1,069 0.03%          798 74.6%         53 4.96%       218    39.5 KB
Lisp                   10 0.02%        1,059 0.03%          934 88.2%         36 3.40%        89    29.6 KB
Emacs Lisp             10 0.02%        1,022 0.03%          754 73.8%        130 12.7%       138    42.1 KB
CSS                     3 0.01%          779 0.02%          516 66.2%         22 2.82%       241    13.5 KB
CMake                  32 0.07%          453 0.01%          348 76.8%         12 2.65%        93    17.9 KB
Vim Script              3 0.01%          311 0.01%          237 76.2%         37 11.9%        37    10.7 KB

Swift                  21 0.04%          298 0.01%          179 60.1%         12 4.03%       107     8.1 KB
 └─ tests               2 9.52%           19 6.38%           11 57.9%          0               8      354 B

Make                   16 0.03%          296 0.01%          217 73.3%         11 3.72%        68     8.0 KB
Lua                     7 0.01%          294 0.01%          194 66.0%         29 9.86%        71     8.0 KB
C Header               18 0.04%          287 0.01%          165 57.5%         45 15.7%        77     6.6 KB
Scheme                  5 0.01%          259 0.01%          209 80.7%         13 5.02%        37     8.5 KB
SQL                     5 0.01%          164 <0.01%         138 84.1%          3 1.83%        23     6.5 KB
Julia                   3 0.01%          147 <0.01%          97 66.0%         22 15.0%        28     5.7 KB
D                       1 <0.01%         142 <0.01%          96 67.6%         20 14.1%        26     5.3 KB
R                       2 <0.01%         141 <0.01%          89 63.1%         12 8.51%        40     5.6 KB
VHDL                    2 <0.01%         123 <0.01%          98 79.7%          0              25     2.4 KB

Go                      4 0.01%           83 <0.01%          55 66.3%          0              28     1.6 KB
 └─ tests               1 25.0%            7 8.43%            4 57.1%          0               3       99 B

Java                    4 0.01%           56 <0.01%          41 73.2%          0              15     1.6 KB
Dart                    1 <0.01%          54 <0.01%          36 66.7%          0              18     1.9 KB
MATLAB                  3 0.01%           46 <0.01%          27 58.7%          6 13.0%        13     1.1 KB
Groovy                  4 0.01%           44 <0.01%          26 59.1%          0              18      931 B
Erlang                  1 <0.01%          43 <0.01%          31 72.1%          3 6.98%         9     1.4 KB
PHP                     2 <0.01%          41 <0.01%          22 53.7%          2 4.88%        17      952 B
HTML                    3 0.01%           25 <0.01%          25 100%           0               0      906 B
C#                      4 0.01%           22 <0.01%          14 63.6%          0               8      499 B
Protocol Buffers        4 0.01%           22 <0.01%          13 59.1%          0               9      360 B
Elixir                  1 <0.01%          14 <0.01%          11 78.6%          0               3      392 B
HCL                     1 <0.01%          12 <0.01%           8 66.7%          0               4      210 B
Objective-C             1 <0.01%           7 <0.01%           5 71.4%          0               2      121 B
Verilog                 1 <0.01%           7 <0.01%           6 85.7%          0               1      125 B
COBOL                   1 <0.01%           6 <0.01%           5 83.3%          0               1      135 B
───────────────────────────────────────────────────────────────────────────────────────────────────────────
Total              47,424 100%     3,840,974 100%     2,713,760 70.7%    152,082 3.96%   975,132   101.5 MB
 └─ tests              12 0.03%          944 0.02%          624 66.1%         20 2.12%       300    30.7 KB

Keywords.

Shell              functions: 95
Python             classes: 325
Rust               enums: 14, structs: 35
Perl               packages: 3
C                  structs: 49
Ruby               classes: 10, modules: 2
JavaScript         classes: 5
Haskell            types: 13
C++                classes: 1, structs: 6
Lisp               classes: 2, functions: 26
Emacs Lisp         functions: 42, macros: 5
Swift              classes: 13, structs: 3
Lua                functions: 37
C Header           structs: 1
Scheme             definitions: 24
SQL                tables: 13, views: 2
Java               classes: 4
Dart               classes: 1
Erlang             modules: 1
C#                 classes: 1
Protocol Buffers   messages: 4
HCL                resources: 1
Objective-C        classes: 1
Verilog            modules: 1
COBOL              divisions: 2, programs: 1

Overview.

Files:   95.5% Nix   2.68% Shell   0.68% Python   1.13% others   [┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃]

Lines:   95.8% Nix   1.67% Shell   1.55% Python   0.96% others   [┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃]

Size:    94.7% Nix   2.11% Shell   1.97% Python   1.20% others   [┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃┃]

Exec time: 0.08 secs
`

`nix run .#mezura -- --diff HEAD~1`
`
v3.4.0

Analyzing targets...
55,491 files found. 47,482 of interest. 0 excluded.

Parsing files...
ok

58 generated files were left out of the counts. Run with '--count-generated' to include them.
'--show-skipped' lists them.

Details.

From 'HEAD~1' (2026-11-09 23:44) to 'this run' (2026-11-12 23:34)

Language            Files        ↓ Lines     %               Code     %          Comments    %              Size
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
Nix                45,293 +1   3,680,370 +51 + <0.01%   2,603,192 +35 + <0.01%    138,678 +2 + <0.01%    96.2 MB +1.4 KB
Shell               1,269 -2      64,026 -2  - <0.01%      42,381 -2  - <0.01%      7,666 -  -            2.1 MB -63 B
Python                321 -       59,721 -   -             43,503 -   -             2,799 -  -            2.0 MB -

Rust                   41 -        7,946 -   -              4,944 -   -               617 -  -          275.5 KB -
 └─ tests               9 -          918 -   -                609 -   -                20 -  -           30.3 KB -

Perl                   19 -        5,183 -   -              3,253 -   -               493 -  -          165.0 KB -
C                      85 -        4,780 -   -              3,121 -   -               288 -  -          142.7 KB -
TypeScript             28 -        4,456 -   -              2,913 -   -               361 -  -          142.7 KB -
Ruby                  147 -        4,230 -   -              3,004 -   -               477 -  -          141.4 KB -
JavaScript             24 -        1,865 -   -              1,320 -   -               105 -  -           82.0 KB -
Haskell                 9 -        1,071 -   -                735 -   -               130 -  -           41.9 KB -
C++                    15 -        1,069 -   -                798 -   -                53 -  -           39.5 KB -
Lisp                   10 -        1,059 -   -                934 -   -                36 -  -           29.6 KB -
Emacs Lisp             10 -        1,022 -   -                754 -   -               130 -  -           42.1 KB -
CSS                     3 -          779 -   -                516 -   -                22 -  -           13.5 KB -
CMake                  32 -          453 -   -                348 -   -                12 -  -           17.9 KB -
Vim Script              3 -          311 -   -                237 -   -                37 -  -           10.7 KB -

Swift                  21 -          298 -   -                179 -   -                12 -  -            8.1 KB -
 └─ tests               2 -           19 -   -                 11 -   -                 0 -  -             354 B -

Make                   16 -          296 -   -                217 -   -                11 -  -            8.0 KB -
Lua                     7 -          294 -   -                194 -   -                29 -  -            8.0 KB -
C Header               18 -          287 -   -                165 -   -                45 -  -            6.6 KB -
Scheme                  5 -          259 -   -                209 -   -                13 -  -            8.5 KB -
SQL                     5 -          164 -   -                138 -   -                 3 -  -            6.5 KB -
Julia                   3 -          147 -   -                 97 -   -                22 -  -            5.7 KB -
D                       1 -          142 -   -                 96 -   -                20 -  -            5.3 KB -
R                       2 -          141 -   -                 89 -   -                12 -  -            5.6 KB -
VHDL                    2 -          123 -   -                 98 -   -                 0 -  -            2.4 KB -

Go                      4 -           83 -   -                 55 -   -                 0 -  -            1.6 KB -
 └─ tests               1 -            7 -   -                  4 -   -                 0 -  -              99 B -

Java                    4 -           56 -   -                 41 -   -                 0 -  -            1.6 KB -
Dart                    1 -           54 -   -                 36 -   -                 0 -  -            1.9 KB -
MATLAB                  3 -           46 -   -                 27 -   -                 6 -  -            1.1 KB -
Groovy                  4 -           44 -   -                 26 -   -                 0 -  -             931 B -
Erlang                  1 -           43 -   -                 31 -   -                 3 -  -            1.4 KB -
PHP                     2 -           41 -   -                 22 -   -                 2 -  -             952 B -
HTML                    3 -           25 -   -                 25 -   -                 0 -  -             906 B -
C#                      4 -           22 -   -                 14 -   -                 0 -  -             499 B -
Protocol Buffers        4 -           22 -   -                 13 -   -                 0 -  -             360 B -
Elixir                  1 -           14 -   -                 11 -   -                 0 -  -             392 B -
HCL                     1 -           12 -   -                  8 -   -                 0 -  -             210 B -
Objective-C             1 -            7 -   -                  5 -   -                 0 -  -             121 B -
Verilog                 1 -            7 -   -                  6 -   -                 0 -  -             125 B -
COBOL                   1 -            6 -   -                  5 -   -                 0 -  -             135 B -
────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
Total              47,424 -1   3,840,974 +49 + <0.01%   2,713,760 +33 + <0.01%    152,082 +2 + <0.01%   101.5 MB +1.3 KB
 └─ tests              12 -          944 -   -                624 -   -                20 -  -           30.7 KB -

Keywords.

Shell              functions: 95
Python             classes: 325
Rust               enums: 14, structs: 35
Perl               packages: 3
C                  structs: 49
Ruby               classes: 10, modules: 2
JavaScript         classes: 5
Haskell            types: 13
C++                classes: 1, structs: 6
Lisp               classes: 2, functions: 26
Emacs Lisp         functions: 42, macros: 5
Swift              classes: 13, structs: 3
Lua                functions: 37
C Header           structs: 1
Scheme             definitions: 24
SQL                tables: 13, views: 2
Java               classes: 4
Dart               classes: 1
Erlang             modules: 1
C#                 classes: 1
Protocol Buffers   messages: 4
HCL                resources: 1
Objective-C        classes: 1
Verilog            modules: 1
COBOL              divisions: 2, programs: 1

Exec time: 1.39 secs
`
